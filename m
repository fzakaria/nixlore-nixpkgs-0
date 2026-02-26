From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: 1.11.3 -> 1.12.0
Date: Thu, 26 Feb 2026 12:10:48 +0000
Message-ID: <494261.c3966222666@nixpkgs.nixlore.dev>
In-Reply-To: <494261@nixpkgs.nixlore.dev>
References: <494261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494261#issuecomment-3966222666
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[ERROR] Failed to download OCR model eng: g-tls-error-quark: TLS support is not available (0)
[INFO] If you are reporting an issue, please copy the logs printed above to the issue body.
[ERROR] Download failed: g-tls-error-quark: TLS support is not available (0)
[INFO] If you are reporting an issue, please copy the logs printed above to the issue body.
```

when trying to download a tesseract model. Probably missing `glib-networking`
