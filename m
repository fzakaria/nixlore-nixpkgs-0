From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [kernel] 6.16.9 - x1 carbon gen 13 not booting
Date: Tue, 30 Sep 2025 08:33:39 +0000
Message-ID: <447381.c3350676509@nixpkgs.nixlore.dev>
In-Reply-To: <447381@nixpkgs.nixlore.dev>
References: <447381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447381#issuecomment-3350676509
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep, same issue,

there is a stack trace in dmessg with most likely error being 

```
DMR ERROR ENCODER:204:DDI PPS 0 panel status timeout
```

for now switched to LTS kernel
