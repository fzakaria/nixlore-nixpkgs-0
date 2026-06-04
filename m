From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Thu, 04 Jun 2026 23:08:01 +0000
Message-ID: <526191.r4432087749@nixpkgs.nixlore.dev>
In-Reply-To: <526191@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#pullrequestreview-4432087749
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that the package builds
- Verified that the stremio server starts correctly
- Verified that playing video works
- Verified that logging in and then playing video works
- Verified that hardware acceleration works
- Verified that changing and storing settings works (to make sure the gsettings stuff works correctly)
- Verified that starting the application through the `.desktop` file works and the icon is displayed correctly on GNOME 50
- Verified that the update script correctly updates from 0.10.0 to 0.10.1

All tested on `x86_64-linux`.

Reviewed-by: thunze <thunze@users.noreply.github.com>
