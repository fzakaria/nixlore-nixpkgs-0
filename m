From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2025.10 -> 1.2026.1
Date: Sat, 17 Jan 2026 13:30:13 +0000
Message-ID: <480976.c3763719158@nixpkgs.nixlore.dev>
In-Reply-To: <480976@nixpkgs.nixlore.dev>
References: <480976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480976#issuecomment-3763719158
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GUI opens, but this update logs this to stdout/stderr 8 times:

```
java.lang.UnsupportedOperationException
        at java.base/java.util.Collections$UnmodifiableCollection.add(Collections.java:1092)
        at net.sourceforge.plantuml.swing.DirWatcher2$1.call(DirWatcher2.java:102)
        at net.sourceforge.plantuml.swing.DirWatcher2$1.call(DirWatcher2.java:96)
        at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:317)
        at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
        at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
        at java.base/java.lang.Thread.run(Thread.java:1583)
```
