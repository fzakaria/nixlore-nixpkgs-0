From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2: mark broken because it will be removed
Date: Fri, 30 Oct 2026 08:42:46 +0000
Message-ID: <545066.c6518718085@nixpkgs.nixlore.dev>
In-Reply-To: <545066@nixpkgs.nixlore.dev>
References: <545066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545066#issuecomment-6518718085
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you please elaborate the CI issues?
> 
> See #523738 and #579408.

The CI evaluation failures are caused by other packages depending on `gtk2`still, and such failure is intentional.

Should we addressed all dependent packages and and that the problem being handled as warnings do causes CI failures, I proposed a workaround in the draft PR #580633.
* PR #580633
