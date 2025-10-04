From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update package uv to have uvx alias
Date: Sat, 04 Oct 2025 20:38:51 +0000
Message-ID: <448616.c3368526213@nixpkgs.nixlore.dev>
In-Reply-To: <448616@nixpkgs.nixlore.dev>
References: <448616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448616#issuecomment-3368526213
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. You're not going to be able to achieve this without modifying the `python3Packages.uv` to be something that the original module outside of nixpkgs is not. If you're just looking for `uvx`, I'd recommend just adding `uv` to your dev-shell or however you reference `uv` in your project / setup.
The `python3Packages.uv` package only contains 1 function, which returns the location of the `uv` binary anyway.

No need to apologize, it's not a trivial project to grok 😄
