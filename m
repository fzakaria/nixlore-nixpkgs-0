From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrodjvu: fix build, use finalAttrs
Date: Fri, 09 Oct 2026 20:43:24 +0000
Message-ID: <572175.r5475167726@nixpkgs.nixlore.dev>
In-Reply-To: <572175@nixpkgs.nixlore.dev>
References: <572175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572175#pullrequestreview-5475167726
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Instead of pinning the python version, let turn off the ResourceWarning with:
```
  env.PYTHONWARNINGS="ignore::ResourceWarning";
```

or better, maybe we can patch directly the tempfile logic
