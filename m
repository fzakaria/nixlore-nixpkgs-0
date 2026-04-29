From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-25.11] libraw: 0.21.4 -> 0.22.1
Date: Wed, 29 Apr 2026 14:13:20 +0000
Message-ID: <514063.c4344538880@nixpkgs.nixlore.dev>
In-Reply-To: <514063@nixpkgs.nixlore.dev>
References: <514063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514063#issuecomment-4344538880
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% sure about the 0.22.0 part, as [there apparently are](https://github.com/LibRaw/LibRaw/blob/0.22.0/Changelog.txt) some API/ABI changes, e.g.
>   * All file offsets are 64-bit now;
>    Note: data callback signature has changed
