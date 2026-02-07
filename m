From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: Remove BASE_PATH from webmanifest
Date: Sat, 07 Feb 2026 13:57:34 +0000
Message-ID: <487825.c3864547766@nixpkgs.nixlore.dev>
In-Reply-To: <487825@nixpkgs.nixlore.dev>
References: <487825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487825#issuecomment-3864547766
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
COPY web/ ./
RUN npm run build \
    && mv dist/BASE_PATH/monacoeditorwork/* dist/assets/ \
    && rm -rf dist/BASE_PATH
```

I think we also need to move the monaco editor assets.
