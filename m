From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Wed, 28 Jan 2026 04:19:26 +0000
Message-ID: <448456.c3808862191@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3808862191
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does the ffmpeg plugin work? i dont even see it attempting to load in my logs, basically using your config, i can see that its built and exists where it should 
```
cp ${ffmpeg-encoder-plugin}/ffmpeg_encoder_plugin.dvcp $out/libs/IOPlugins/ffmpeg_encoder_plugin.dvcp.bundle/Contents/Linux-x86-64/
```
