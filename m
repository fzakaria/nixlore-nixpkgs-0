From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wapiti: 3.2.4 -> 3.2.5
Date: Sun, 07 Sep 2025 01:27:41 +0000
Message-ID: <440789.r3194053345@nixpkgs.nixlore.dev>
In-Reply-To: <440789@nixpkgs.nixlore.dev>
References: <440789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440789#pullrequestreview-3194053345
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs on x64 NixOS:

```
wapiti --url https://google.com -o ~/temp/

     __    __            _ _   _ _____
    / / /\ \ \__ _ _ __ (_) |_(_)___ /
    \ \/  \/ / _` | '_ \| | __| | |_ \
     \  /\  / (_| | |_) | | |_| |___) |
      \/  \/ \__,_| .__/|_|\__|_|____/
                  |_|                 
Wapiti 3.2.5 (wapiti-scanner.github.io)
[*] You are lucky! Full moon tonight.

[*] Launching module xss
[*] 1 pages were previously attacked and will be skipped

[*] Launching module ssl
[*] 1 pages were previously attacked and will be skipped

[*] Launching module file
[*] 1 pages were previously attacked and will be skipped

[*] Launching module sql
[*] 1 pages were previously attacked and will be skipped

[*] Launching module exec
[*] 1 pages were previously attacked and will be skipped

[*] Launching module upload
[*] 1 pages were previously attacked and will be skipped

[*] Launching module ssrf
[*] 1 pages were previously attacked and will be skipped

[*] Launching module redirect
[*] 1 pages were previously attacked and will be skipped

[*] Launching module permanentxss
[*] 1 pages were previously attacked and will be skipped

[*] Generating report...
A report has been generated in the file /home/zoid/temp/
Open /home/zoid/temp/google.com_09072025_0127.html with a browser to see this report.
```

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
