From: "vbindal" <vbindal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `shopify-cli`
Date: Sat, 24 Jan 2026 12:08:32 +0000
Message-ID: <476726.c3794536806@nixpkgs.nixlore.dev>
In-Reply-To: <476726@nixpkgs.nixlore.dev>
References: <476726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476726#issuecomment-3794536806
X-GitHub-Login: vbindal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on this! I've reproduced the ENOTDIR error with Node 24 and I'm currently verifying the fix by pinning pnpm to nodejs_22 as suggested. I'll open a PR shortly.
