From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: remove references to nodejs source
Date: Tue, 24 Mar 2026 16:12:53 +0000
Message-ID: <503029.c4119550681@nixpkgs.nixlore.dev>
In-Reply-To: <503029@nixpkgs.nixlore.dev>
References: <503029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503029#issuecomment-4119550681
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably point to nodejs-slim and not nodejs as its runtime, since it doesn't need npm or corepack, which would save another ~30mb or so.
