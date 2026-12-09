From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: remove unused gnutls dependency
Date: Wed, 09 Dec 2026 16:12:53 +0000
Message-ID: <599731.c7557672771@nixpkgs.nixlore.dev>
In-Reply-To: <599731@nixpkgs.nixlore.dev>
References: <599731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599731#issuecomment-7557672771
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit it with diffoscope and there seems to be a whole bunch of changes after this patch. Many of them innocuous like store paths & build-ids, but not all of them. Some look like hash-map iteration reproducibility with things not being in-order but it's hard to tell as the diffs are so large.
