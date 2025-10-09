From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Thu, 09 Oct 2025 08:36:18 +0000
Message-ID: <449266.c3384758752@nixpkgs.nixlore.dev>
In-Reply-To: <449266@nixpkgs.nixlore.dev>
References: <449266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449266#issuecomment-3384758752
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locally I worked round this by adding `"tests/unit/customizations"` to `disabledTestPaths`, but I didn't investigate to see if there's a better fix. I've only used a small subset of the functionality, but haven't run into any issues yet.
