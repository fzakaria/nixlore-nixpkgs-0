From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Thu, 28 Aug 2025 21:42:26 +0000
Message-ID: <431973.c3235022729@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3235022729
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova it's the inductor compile cache:

```
lib/python3.13/site-packages/torch/_inductor/codecache.py", line 2344, in _get_file_checksum
    cmd_output = subprocess.run(
        ("openssl", "sha512", filename), capture_output=True, text=True
    )
```

probably needs a path substitution.
