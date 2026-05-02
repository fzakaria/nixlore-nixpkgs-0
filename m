From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: fix deps fetch by pinning go and providing hashes
Date: Sat, 02 May 2026 17:44:01 +0000
Message-ID: <512623.c4364376993@nixpkgs.nixlore.dev>
In-Reply-To: <512623@nixpkgs.nixlore.dev>
References: <512623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512623#issuecomment-4364376993
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ejiektpobehuk 
My pleasure! Glad we are making progress. :]

- I have added a comment above but separate from the `depsHash` paragraph with instructions as well as a shell one-liner that can provide the latest hashes when things change.
- You are right we do not need the extra hashes, but I think it best to leave the `_GO_SDKS` dictionary as close to the what the tooling expects it to look like as possible. I think 2 extra lines is well worth reducing the amount of headaches this can cause us.
