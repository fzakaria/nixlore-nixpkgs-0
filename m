From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Tue, 07 Apr 2026 01:41:43 +0000
Message-ID: <494583.c4195953892@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4195953892
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it won't, because the policy, in this situation, only has effect if the variable is not typed. If the variable is typed, it will not work, whether the policy is set to OLD or NEW. Looks like an upstream change is needed to properly handle this.

In that case I think we're safe for the entire duration of the Tentacle release, which is a good start.
Could you please confirm that the [change in the comment from the last push](https://github.com/NixOS/nixpkgs/compare/bc5e43ffc3bfdfe1dd3d6f3cf2453c0b834c8e4d..89a57787fa0a09d140a7549b933d3aced04c33e3) reflects the state of affairs properly?
