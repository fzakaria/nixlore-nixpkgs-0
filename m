From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.torchWithRocm: Memory access fault on Strix Halo AMD RYZEN AI MAX+ 395 w/ Radeon 8060S (GFX1151)
Date: Wed, 24 Dec 2025 23:20:32 +0000
Message-ID: <472876.c3690603648@nixpkgs.nixlore.dev>
In-Reply-To: <472876@nixpkgs.nixlore.dev>
References: <472876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472876#issuecomment-3690603648
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah if you add the missing move to device for the input it succeeds with:

```
Now entering the Python environment...
Model moved to device cuda
DummyNet(
 (fc1): Linear(in_features=10, out_features=5, bias=True)
 (fc2): Linear(in_features=5, out_features=1, bias=True)
)
Output shape: torch.Size([1, 1])
```
