From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow: 2.19.0 -> 2.20.0
Date: Thu, 11 Sep 2025 10:29:21 +0000
Message-ID: <436579.c3279796344@nixpkgs.nixlore.dev>
In-Reply-To: <436579@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579#issuecomment-3279796344
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Frigate really needs a more recent protobuf version in onnxruntime, but that breaks other consumers.

Do you think blocking this because of `frigate` is the right decision? I'm genuinely asking.
Because, on the other side, our current version of `tensorflow` (and thus, all of its dependees) are unusable with python 3.13.
