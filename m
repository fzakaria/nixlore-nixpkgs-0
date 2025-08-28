From: "xavwe" <xavwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins.epubmerge: init at 3.2.0
Date: Thu, 28 Aug 2025 09:37:46 +0000
Message-ID: <435104.c3232740964@nixpkgs.nixlore.dev>
In-Reply-To: <435104@nixpkgs.nixlore.dev>
References: <435104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435104#issuecomment-3232740964
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback!

---

> Maybe we could place the result directly at $out, instead of out/{pname}.zip.

You mean like this?

```diff
- mkdir -p $out
- cp $src $out/${pname}.zip
+ cp $src $out
```

---

Is it a best practice to do so? (Sorry, I am quite new to nixpkgs.)
