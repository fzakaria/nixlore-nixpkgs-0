From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: 0.14.0 -> 0.14.1
Date: Thu, 04 Dec 2025 07:08:49 +0000
Message-ID: <467536.c3610620445@nixpkgs.nixlore.dev>
In-Reply-To: <467536@nixpkgs.nixlore.dev>
References: <467536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467536#issuecomment-3610620445
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange, especially that part:

```
fatal: unable to access 'https://github.com/typst/typst-dev-assets/': Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access 'https://github.com/typst/typst-dev-assets/': Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access 'https://github.com/typst/typst-dev-assets/': Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 03addcfb64f3f95209464a521e6aa49645bd271a from https://github.com/typst/typst-dev-assets.
```

Is it fetching data during the build? How come `nixpkgs-review` had no issue ?
