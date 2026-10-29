From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discourse: 2026.9.1 -> 2026.10.2
Date: Thu, 29 Oct 2026 22:41:01 +0000
Message-ID: <580608.c6510176615@nixpkgs.nixlore.dev>
In-Reply-To: <580608@nixpkgs.nixlore.dev>
References: <580608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580608#issuecomment-6510176615
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Down to
```
discourse: must succeed: curl -sS -f https://acme.test/posts -X POST -H "Content-Type: application/json" -H "Api-Key: $(<api_key)" -H "Api-Username: system" -d '{"archetype":"private_message","raw":"This is a test message.","target_recipients":"alice","title":"Private message"}' 
discourse # curl: (22) The requested URL returned error: 500
discourse: output: 
!!! Traceback (most recent call last):
!!!   File "<string>", line 16, in <module>
!!!     discourse.succeed(
!!! 
!!! RequestedAssertionFailed: command `curl -sS -f https://acme.test/posts -X POST -H "Content-Type: application/json" -H "Api-Key: $(<api_key)" -H "Api-Username: system" -d '{"archetype":"private_message","raw":"This is a test message.","target_recipients":"alice","title":"Private message"}' ` failed (exit code 22)
```
