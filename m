From: "vvoland" <vvoland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minikube: docker driver doesn't work
Date: Mon, 19 Oct 2026 12:28:58 +0000
Message-ID: <496177.c6267221091@nixpkgs.nixlore.dev>
In-Reply-To: <496177@nixpkgs.nixlore.dev>
References: <496177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496177#issuecomment-6267221091
X-GitHub-Login: vvoland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this would be fixed by https://github.com/moby/moby/pull/53981.

I hit this outside of NixOS but looks like the root cause is the same.
