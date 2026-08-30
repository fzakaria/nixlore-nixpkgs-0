From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: euphonica: album covers fail to load and are repeatedly cached
Date: Sun, 30 Aug 2026 12:49:52 +0000
Message-ID: <557510.c5468785904@nixpkgs.nixlore.dev>
In-Reply-To: <557510@nixpkgs.nixlore.dev>
References: <557510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557510#issuecomment-5468785904
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> message: "Unrecognised image file format",
> ```

I don't get this error. I do get sometimes:

```
[src/cache/controller.rs:222:17] e = "This album's metadata does not provide any image."
```

And indeed some of my albums don't contain cover images metadata.
