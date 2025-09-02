From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.138.1 -> 1.140.1
Date: Tue, 02 Sep 2025 16:56:36 +0000
Message-ID: <437776.c3246108306@nixpkgs.nixlore.dev>
In-Reply-To: <437776@nixpkgs.nixlore.dev>
References: <437776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437776#issuecomment-3246108306
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I tried using the same pnpm deploy for the cli and it appears to work wonderfully! It only copies the (few) dependencies needed by the cli and all features appear to work, I was able to upload a photo to my immich instance.

Here's the patch for that: [0002-immich-cli-build-correctly-with-pnpm.patch](https://github.com/user-attachments/files/22100137/0002-immich-cli-build-correctly-with-pnpm.patch)
