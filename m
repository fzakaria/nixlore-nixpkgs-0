From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: init at 1.0.0
Date: Thu, 13 Nov 2025 12:55:24 +0000
Message-ID: <459902.c3527685354@nixpkgs.nixlore.dev>
In-Reply-To: <459902@nixpkgs.nixlore.dev>
References: <459902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459902#issuecomment-3527685354
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea what's with the Darwin failures?

Seems like GitHub has the DNS misconfigured for their darwin boxes?
https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/19331601969/job/55295802337#step:6:389
```
Could not resolve host: github.com (Could not contact DNS servers)
```
