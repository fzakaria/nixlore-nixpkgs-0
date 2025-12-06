From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.16.11 -> 0.16.12
Date: Sat, 06 Dec 2025 18:16:04 +0000
Message-ID: <468332.r3548023574@nixpkgs.nixlore.dev>
In-Reply-To: <468332@nixpkgs.nixlore.dev>
References: <468332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468332#pullrequestreview-3548023574
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `apiDeps` and `extensionManagerDeps` hashes should not have changed; they should be the same as 0.16.11. The update here is causing hash mismatches.

This should probably also add an explicit dependency on `libxml2`, thought it will build fine without since it ends up here by way of Qt. See https://github.com/vicinaehq/vicinae/pull/780#issuecomment-3599672229.
