From: "bdim404" <bdim404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Sat, 09 Aug 2025 16:37:52 +0000
Message-ID: <432020.c3171907919@nixpkgs.nixlore.dev>
In-Reply-To: <432020@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#issuecomment-3171907919
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,  @DontEatOreo @drupol I successfully modified it to be buildable upstream and successfully built it locally, based on minimal changes made by the previous maintainer.

As I mentioned earlier, there is currently a problem with the official upstream packages-lock file, which has not been updated for two weeks. The upstream author used for this update has submitted a PR to the official source, and I am temporarily using this author's upstream as the build upstream.
