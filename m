From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: deprecate `settings.ephemeral_node_inactivity_timeout`
Date: Fri, 10 Jul 2026 03:16:23 +0000
Message-ID: <540175.c4931648921@nixpkgs.nixlore.dev>
In-Reply-To: <540175@nixpkgs.nixlore.dev>
References: <540175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540175#issuecomment-4931648921
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

very weird evaluation error when using `lib.mkRenamedOptionModule ...` [1]:

```
...
       error: evaluation aborted with the following error message: 'cannot find attribute 'services.headscale.settings.ephemeral_node_inactivity_timeout''
```

which is why it differs from rest of module

[1] https://github.com/NixOS/nixpkgs/actions/runs/29064513166/job/86273174119#step:5:493
