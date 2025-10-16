From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Thu, 16 Oct 2025 12:32:44 +0000
Message-ID: <451068.rc2435741145@nixpkgs.nixlore.dev>
In-Reply-To: <451068.rc2434797347@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev> <451068.rc2434797347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#discussion_r2435741145
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix

looks like using SOURCE_DATE_EPOCH is causing a weird update loop with winboat.
I've finally managed to get the crossbuilt binary to work, and it looks like we can avoid setting the BUILT_TIMESTAMP, what do you say?

I'll push the new changes after I do a full test again, I've made sure that the executable does work and the service is usable within the vm without issues, but just for to rid myself of any paranoia I am going to wipe the board clean and redo a full install test.
