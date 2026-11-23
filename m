From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: fall back to tesseract OCR mode 12
Date: Mon, 23 Nov 2026 00:35:37 +0000
Message-ID: <573053.c7088476403@nixpkgs.nixlore.dev>
In-Reply-To: <573053@nixpkgs.nixlore.dev>
References: <573053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573053#issuecomment-7088476403
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, https://pyimagesearch.com/2021/11/15/tesseract-page-segmentation-modes-psms-explained-how-to-improve-your-ocr-accuracy/ claims it's "essentially identical to --psm 11", but the author also didn't got it to work, upstream docs don't even mention psm12: https://tesseractocr.org/doc/#psm :-(

What I'd be interested in, how does psm12 perform for us?

While what we have here might be the ideal middle-ground solution I'm not 100% sure yet. Like, either it works pretty well for us and we might want to make it the default or the other extreme, firefox_decrypt being the only one benefitting from that and I wonder if that might be a datapoint to discuss making psm configurable for OCR invocations.
