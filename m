From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepfilternet: use forced system jemalloc
Date: Fri, 30 Oct 2026 17:09:28 +0000
Message-ID: <580691.r5715897718@nixpkgs.nixlore.dev>
In-Reply-To: <580691@nixpkgs.nixlore.dev>
References: <580691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580691#pullrequestreview-5715897718
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `deepfilternet` builds on `x86_64-linux`
- Verified basic functionality of the reverse dependency `easyeffects` and its "Deep Noise Removal" effect, which uses deepfilternet

Reviewed-by: thunze <thunze@users.noreply.github.com>
