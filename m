From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: use `fetchzip` instead of `fetchurl` for fetching zips?
Date: Sat, 23 May 2026 13:22:49 +0000
Message-ID: <498552.c4525482373@nixpkgs.nixlore.dev>
In-Reply-To: <498552@nixpkgs.nixlore.dev>
References: <498552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498552#issuecomment-4525482373
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think renaming fetchzip to avoid confusion is a good idea
naming ideas:
- name after its purpose:`fetchDynamicArchive` @pancaek 
- name after what it does: `fetchurlDecompress`, `fetchurlUnarchive`, `fetchArchiveExtract`

i personally like `fetchurlDecompress`

thoughts? better naming ideas?
