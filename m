From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstPackages: sync with Typst Universe as of 2026-11-29
Date: Tue, 01 Dec 2026 14:29:51 +0000
Message-ID: <595040.c7314346624@nixpkgs.nixlore.dev>
In-Reply-To: <595040@nixpkgs.nixlore.dev>
References: <595040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595040#issuecomment-7314346624
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are other known issues with the update script tbh. 

https://github.com/NixOS/nixpkgs/issues/567227 homepages should be set to the homepage of the latest version for all versions

https://github.com/NixOS/nixpkgs/issues/507682 missing deps of some packages.

This issue (pulling deps of templates) and the missing deps issue can probably [be solved with this](https://github.com/NixOS/nixpkgs/issues/507682#issuecomment-4832335544)
