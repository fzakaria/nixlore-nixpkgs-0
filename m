From: "hensoko" <hensoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.waste_collection_schedule: jumomind fix encoding
Date: Mon, 16 Feb 2026 23:55:08 +0000
Message-ID: <491008.c3911042564@nixpkgs.nixlore.dev>
In-Reply-To: <491008@nixpkgs.nixlore.dev>
References: <491008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491008#issuecomment-3911042564
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
you're right, the pymupdf change is unrelated, the brotli fix is required though for  this integration to function with jumomind sources.
I understand the struggle with handling upstream patches and appreciate the hint with the overlay.
