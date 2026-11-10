From: "Bwc9876" <Bwc9876@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle: fix module and package for Moodle 5.1+
Date: Tue, 10 Nov 2026 19:34:09 +0000
Message-ID: <527493.r5848129895@nixpkgs.nixlore.dev>
In-Reply-To: <527493@nixpkgs.nixlore.dev>
References: <527493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527493#pullrequestreview-5848129895
X-GitHub-Login: Bwc9876
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Was able to confirm this fix works for me.

I also had to set the `Authorization` header to pass-through to Moodle for LTI dynamic registration.

Reviewed-by: Bwc9876 <Bwc9876@users.noreply.github.com>
