From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Thu, 16 Oct 2025 11:48:30 +0000
Message-ID: <451068.rc2435603029@nixpkgs.nixlore.dev>
In-Reply-To: <451068.rc2434797347@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev> <451068.rc2434797347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#discussion_r2435603029
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix

I've force pushed with the following changes
- seprated derrivations for server and winboat front end
- used `$SOURCE_DATE_EPOCH` as instructed (thanks for this code snippet I appreciate it :)
