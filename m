From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] segger-jlink: drop
Date: Sat, 11 Oct 2025 20:38:43 +0000
Message-ID: <447868.r3327575793@nixpkgs.nixlore.dev>
In-Reply-To: <447868@nixpkgs.nixlore.dev>
References: <447868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447868#pullrequestreview-3327575793
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks; this seems sensible to me. Sorry for dropping the ball on responding to the feedback on the original PR.

I do worry a little about dropping the command‐line tools and then re‐adding them, since users will get an error between now and then and may not realize they were re‐added. Perhaps it would be best to keep the package as `segger-jlink`, only dropping the GUI components, and maybe it a separate `lib` output, which would eliminate the need for `segger-jlink-headless`?

However, I don’t want to block the removal of Qt 4 on that, since you’re the maintainer :) So if you’d rather do it this way and worry about re‐adding the missing stuff later I’m happy to merge this as‐is. Feel free to ping me if you’d like to land this as‐is, as I might forget to circle back around again…

(The description of `segger-jlink-headless` seems inaccurate if it lacks the command‐line tools, though.)

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
