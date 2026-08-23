From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Sun, 23 Aug 2026 08:56:21 +0000
Message-ID: <513864.c5385172387@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5385172387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already looked over the code and yeah, it was a lot and it is complex, so removing conditions is favorable idea.

I use pfdium through pypdfium2 and then ocrmypdf and paperless-ngx, so what mara wrote also applies for me.

My biggest problem is that I do not like bazel and how it makes everything rather complicated as it is so incompatible with how we are doing things and then the resulting lots of vendored libraries. Nothing you can change really.
