From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: update all packages
Date: Wed, 03 Sep 2025 13:30:48 +0000
Message-ID: <439288.c3249273106@nixpkgs.nixlore.dev>
In-Reply-To: <439288@nixpkgs.nixlore.dev>
References: <439288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439288#issuecomment-3249273106
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream replaced go-bindata with the native embed package in https://github.com/k3s-io/k3s/commit/8fff7f573b1a345081d1fbf55aea450b5a164df7. That was the reason why manifests and static charts were missing in our builds. The last commit fixes the builder accordingly and adds the bundled traefik deployment to the tests. Should be good now
