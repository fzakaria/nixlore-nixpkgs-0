From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: avoid builtin libraries where possible
Date: Tue, 30 Sep 2025 15:59:31 +0000
Message-ID: <444063.c3352865565@nixpkgs.nixlore.dev>
In-Reply-To: <444063@nixpkgs.nixlore.dev>
References: <444063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444063#issuecomment-3352865565
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood When executing Godot 4.5 (non-mono), I get the following error message:

https://github.com/user-attachments/assets/64ecc885-91fb-4d90-b728-803d010713ad

~~I think, it may be related to the `mbedtls` change.~~

Update: Nevermind. This error also shows up in Godot 4.5 (from nixpkgs-master) (which does NOT include this PR). False positive.
