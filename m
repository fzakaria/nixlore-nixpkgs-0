From: "willfish" <willfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forte: init at 1.1.0
Date: Wed, 02 Sep 2026 18:05:44 +0000
Message-ID: <559180.c5514120459@nixpkgs.nixlore.dev>
In-Reply-To: <559180@nixpkgs.nixlore.dev>
References: <559180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559180#issuecomment-5514120459
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh interesting so it looks like one of my tests is failing due to insufficient permissions in the mac runner:

>  forte> panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered, repanicked]

So I guess I need to either skip that test (which passes on my mac mini) to pass the checkPhase or I fix the runner somehow
