From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: fix build, 0.10.3 -> 0.10.5
Date: Fri, 21 Nov 2025 18:02:50 +0000
Message-ID: <463705.c3564096027@nixpkgs.nixlore.dev>
In-Reply-To: <463705@nixpkgs.nixlore.dev>
References: <463705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463705#issuecomment-3564096027
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(non-blocking) Everything seems to work for me now. I only ran into two issues. Firstly jumping into worlds doesn't work from the home page (only from the modpack page), this will probably be fixed by updating the launcher to a newer version. Secondly the launcher is not able to download its own java installation (there are some issues relating that on modrinth's repository).

```
JRE error: Could not check Java version at path /home/username
/.local/share/ModrinthApp/meta/java_versions/zulu21.46.19-ca-jre21.0.9-linux_x64/bin/java
```

Setting the java path manually fixes this.

Edit: I tried updating the package locally to 0.10.20 and it works without any extra steps. This also fixes issue 1.
