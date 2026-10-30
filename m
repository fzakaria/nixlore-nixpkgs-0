From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.98 -> 1.0.105
Date: Fri, 30 Oct 2026 15:09:58 +0000
Message-ID: <580161.c6526090376@nixpkgs.nixlore.dev>
In-Reply-To: <580161@nixpkgs.nixlore.dev>
References: <580161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580161#issuecomment-6526090376
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@me-and it works in https://github.com/NixOS/nixpkgs/pull/581008 but it feels fragile/brittle. I think some sort of withAudio arg for the derivation to only include the onnxruntime-genai/pulseaudio stuff makes sense if we want to keep it. LMK what you think, I'll probably never use it but it was a good learning opportunity.
