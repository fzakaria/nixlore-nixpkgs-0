From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] libqb: fix sources hash
Date: Thu, 29 Jan 2026 12:01:59 +0000
Message-ID: <483038.c3817218193@nixpkgs.nixlore.dev>
In-Reply-To: <483038@nixpkgs.nixlore.dev>
References: <483038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483038#issuecomment-3817218193
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in #469725 and #468102, this is because of the way upstream uses `.gitattributes`. A fix for this has already been merged to `master`.

We should backport #468102 instead.

Edit: See #485029
