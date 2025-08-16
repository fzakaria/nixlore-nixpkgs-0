From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpt4all-cuda: use gcc12 for cuda (fixes build)
Date: Sat, 16 Aug 2025 21:55:15 +0000
Message-ID: <434165.c3193927850@nixpkgs.nixlore.dev>
In-Reply-To: <434165@nixpkgs.nixlore.dev>
References: <434165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434165#issuecomment-3193927850
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds with 
```
  gpt4all-cuda = gpt4all.override {
    cudaSupport = true;
    cudaPackages = cudaPackages_12_6;
  };

```
