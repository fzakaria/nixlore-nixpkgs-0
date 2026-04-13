From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.11] openafs: improve CellServDB options and add test
Date: Mon, 13 Apr 2026 20:48:30 +0000
Message-ID: <509724.c4239532154@nixpkgs.nixlore.dev>
In-Reply-To: <509724@nixpkgs.nixlore.dev>
References: <509724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509724#issuecomment-4239532154
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting this will allow us to then backport

- #491442

after which we can use the merge bot to automate future backports (which are needed regularly to patch the kernel module for compatibility with backported Linux kernel updates).
