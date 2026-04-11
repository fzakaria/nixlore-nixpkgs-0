From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_4: 3.4.8 -> 3.4.9
Date: Sat, 11 Apr 2026 09:58:50 +0000
Message-ID: <499156.c4229228890@nixpkgs.nixlore.dev>
In-Reply-To: <499156@nixpkgs.nixlore.dev>
References: <499156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499156#issuecomment-4229228890
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe @Mic92 can look at this?  (introduced the failing check in 42a4f2fd0ae)  The change of behavior might come from autoconf's changes around C23 (607db486b1c5).
