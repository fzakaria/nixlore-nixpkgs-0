From: "indiv0" <indiv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate 0.17.0-beta2
Date: Thu, 05 Feb 2026 03:01:26 +0000
Message-ID: <483174.c3850804546@nixpkgs.nixlore.dev>
In-Reply-To: <483174@nixpkgs.nixlore.dev>
References: <483174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483174#issuecomment-3850804546
X-GitHub-Login: indiv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I'm not too familiar with Python packaging (especially as regards to Tensorflow). Is it at all feasible for us to introduce derivations to build Tensorflow from source, instead of consuming binary wheels? If I understand correctly, your work on ai-edge-litert was to move away from onnxruntime but it seems like Frigate 17 will rely on it again via sherpa-onnx, unless we patch that out too?
