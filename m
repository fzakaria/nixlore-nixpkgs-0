From: "jfietz" <jfietz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix failing dependency (ffmpeg)
Date: Fri, 30 Jan 2026 02:06:18 +0000
Message-ID: <485120.rc2744306970@nixpkgs.nixlore.dev>
In-Reply-To: <485120.patch.ba813f8704dd@nixpkgs.nixlore.dev>
References: <485120@nixpkgs.nixlore.dev> <485120.patch.ba813f8704dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485120#discussion_r2744306970
X-GitHub-Login: jfietz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix

Should this instead be applied to ffmpeg? For me, ffmpeg is failing with the exact same error
