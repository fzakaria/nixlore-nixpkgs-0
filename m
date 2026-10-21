From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: use cacert for the google-api-client trust store
Date: Wed, 21 Oct 2026 11:53:11 +0000
Message-ID: <576575.r5599226571@nixpkgs.nixlore.dev>
In-Reply-To: <576575@nixpkgs.nixlore.dev>
References: <576575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576575#pullrequestreview-5599226571
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the plan is to have the NixOS cacert store injected, I think this is fine. If we just want to fix the references security issues, replacing the google-api jar with a more recent one that has a fixes itself would be preferable in my opinion.
