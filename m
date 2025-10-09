From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen-guest-agent: service file has duplicate sections
Date: Thu, 09 Oct 2025 21:05:12 +0000
Message-ID: <450370.c3387486591@nixpkgs.nixlore.dev>
In-Reply-To: <450370@nixpkgs.nixlore.dev>
References: <450370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450370#issuecomment-3387486591
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `systemd.services.xen-guest-agent.wantedBy = [ "multi-user.target" ];`

This is already specified by upstream: https://gitlab.com/xen-project/xen-guest-agent/-/blob/5c274e651c29f92fc0c418fda486373b0f34f0da/startup/xen-guest-agent.service#L10
