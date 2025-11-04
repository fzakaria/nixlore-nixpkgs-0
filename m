From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-download-manager: 0.2.1 -> 0.2.2
Date: Tue, 04 Nov 2025 01:19:11 +0000
Message-ID: <453236.c3483292757@nixpkgs.nixlore.dev>
In-Reply-To: <453236@nixpkgs.nixlore.dev>
References: <453236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453236#issuecomment-3483292757
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most `.passthru.tests` of reverse deps pass. The VM test for `lomiri-music-app` gets stuck, but it's just OCR struggling to decypher the text on screen. Same issue on master, will fix separately.
