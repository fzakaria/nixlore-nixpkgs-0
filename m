From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: fall back to tesseract OCR mode 12
Date: Sun, 22 Nov 2026 16:50:18 +0000
Message-ID: <573053.c7082379456@nixpkgs.nixlore.dev>
In-Reply-To: <573053@nixpkgs.nixlore.dev>
References: <573053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573053#issuecomment-7082379456
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am no OCR expert either, but I think 12 is not _strictly_ additive. It may be good enough for our tests, I don't know about that. We would need to run all of them to confirm. (Alternatively, we could have a mode knob that a test case like the problematic firefox one could opt-in.)
