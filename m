From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: 1.0.0 -> 1.1.0
Date: Sat, 15 Nov 2025 04:03:21 +0000
Message-ID: <461805.c3535652372@nixpkgs.nixlore.dev>
In-Reply-To: <461805@nixpkgs.nixlore.dev>
References: <461805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461805#issuecomment-3535652372
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failures are due to an issue with github: 
```
source> fatal: unable to access 'https://github.com/ZL-Audio/ZLEqualizer.git/': Could not resolve host: github.com (Could not contact DNS servers)
```
https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/19383790834/job/55468241069#step:6:389
