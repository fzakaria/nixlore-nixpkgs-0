From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {,nixos/}postfix: remove setgid from sendmail wrapper, remove mailq wrapper
Date: Fri, 13 Nov 2026 19:55:44 +0000
Message-ID: <570671.r5897162615@nixpkgs.nixlore.dev>
In-Reply-To: <570671@nixpkgs.nixlore.dev>
References: <570671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570671#pullrequestreview-5897162615
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue in the helper execution failure path:
