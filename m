From: "zax71" <zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicq: 1.9.7.3 -> 1.9.9.0
Date: Tue, 13 Oct 2026 18:54:16 +0000
Message-ID: <572437.c6152847749@nixpkgs.nixlore.dev>
In-Reply-To: <572437@nixpkgs.nixlore.dev>
References: <572437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572437#issuecomment-6152847749
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, was this tested? Using it in such a way that it's not in my NixOS config, just locally built I cannot get beyond the initial startup screen with the below error. This is triggered by clicking "Simple Generic" in the UI

```
Expression 'ret' failed in 'src/hostapi/alsa/pa_linux_alsa.c', line: 1742
Expression 'AlsaOpen( hostApi, parameters, streamDir, &pcm )' failed in 'src/hostapi/alsa/pa_linux_alsa.c', line: 1774
Expression 'ret' failed in 'src/hostapi/alsa/pa_linux_alsa.c', line: 1818
xdg_surface#53: error 3: must ack the initial configure before attaching buffer
```
