From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior2: fix build with cmake>=4
Date: Thu, 09 Oct 2025 14:31:00 +0000
Message-ID: <450177.c3386159811@nixpkgs.nixlore.dev>
In-Reply-To: <450177@nixpkgs.nixlore.dev>
References: <450177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450177#issuecomment-3386159811
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/6d44798b-76b7-44f5-861d-8ff639088e12

`cmake_minimum_required` would need to be adjusted in *all* files for it to work.
Seeing as 2.x receives no more updates, the likelyhood of upstream pushing a version upgrading cmake (and our nixpkgs cli flag subsequently actually *downgrading* it) seems negligible, and fixing all these occurences would be a lot of find+replace. So i am willing to accept the CLI flag here.
