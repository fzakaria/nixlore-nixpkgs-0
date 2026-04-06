From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: propagate infrared-protocols
Date: Mon, 06 Apr 2026 15:25:41 +0000
Message-ID: <507279.c4193116290@nixpkgs.nixlore.dev>
In-Reply-To: <507279@nixpkgs.nixlore.dev>
References: <507279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507279#issuecomment-4193116290
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wheel seems to follow pyproject.toml:
```
Requires-Dist: aiodns==4.0.0
Requires-Dist: aiogithubapi==26.0.0
Requires-Dist: aiohttp==3.13.5
Requires-Dist: aiohttp_cors==0.8.1
Requires-Dist: aiohttp-fast-zlib==0.3.0
Requires-Dist: aiohttp-asyncmdnsresolver==0.1.1
Requires-Dist: aiozoneinfo==0.2.3
Requires-Dist: annotatedyaml==1.0.2
Requires-Dist: astral==2.2
Requires-Dist: async-interrupt==1.2.2
Requires-Dist: attrs==25.4.0
Requires-Dist: atomicwrites-homeassistant==1.4.1
Requires-Dist: audioop-lts==0.2.1
Requires-Dist: awesomeversion==25.8.0
Requires-Dist: bcrypt==5.0.0
Requires-Dist: certifi>=2021.5.30
Requires-Dist: ciso8601==2.3.3
Requires-Dist: cronsim==2.7
Requires-Dist: fnv-hash-fast==2.0.0
Requires-Dist: hass-nabucasa==2.2.0
Requires-Dist: httpx==0.28.1
Requires-Dist: home-assistant-bluetooth==1.13.1
Requires-Dist: ifaddr==0.2.0
Requires-Dist: Jinja2==3.1.6
Requires-Dist: lru-dict==1.3.0
Requires-Dist: PyJWT==2.10.1
Requires-Dist: cryptography==46.0.5
Requires-Dist: Pillow==12.1.1
Requires-Dist: propcache==0.4.1
Requires-Dist: pyOpenSSL==26.0.0
Requires-Dist: orjson==3.11.7
Requires-Dist: packaging>=23.1
Requires-Dist: psutil-home-assistant==0.0.1
Requires-Dist: python-slugify==8.0.4
Requires-Dist: PyYAML==6.0.3
Requires-Dist: requests==2.33.1
Requires-Dist: securetar==2026.2.0
Requires-Dist: SQLAlchemy==2.0.41
Requires-Dist: standard-aifc==3.13.0
Requires-Dist: standard-telnetlib==3.13.0
Requires-Dist: typing-extensions<5.0,>=4.15.0
Requires-Dist: ulid-transform==2.2.0
Requires-Dist: urllib3>=2.0
Requires-Dist: uv==0.11.1
Requires-Dist: voluptuous==0.15.2
Requires-Dist: voluptuous-serialize==2.7.0
Requires-Dist: voluptuous-openapi==0.2.0
Requires-Dist: yarl==1.23.0
Requires-Dist: webrtc-models==0.3.0
Requires-Dist: zeroconf==0.148.0
```
I don't understand how that makes any sense. Why do people now need to enable infrared or else.
