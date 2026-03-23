From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Mon, 23 Mar 2026 08:06:32 +0000
Message-ID: <502320.r3989956724@nixpkgs.nixlore.dev>
In-Reply-To: <502320@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#pullrequestreview-3989956724
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ./result/bin/tinkey
Exception in thread "main" java.lang.NoClassDefFoundError: java/util/logging/Logger
	at com.google.protobuf.RuntimeVersion.<clinit>(RuntimeVersion.java:41)
	at com.google.crypto.tink.proto.RegistryConfig.<clinit>(RegistryConfig.java:23)
	at com.google.crypto.tink.daead.DeterministicAeadConfig.<clinit>(DeterministicAeadConfig.java:49)
	at com.google.crypto.tink.tinkey.Tinkey.main(Tinkey.java:37)
Caused by: java.lang.ClassNotFoundException: java.util.logging.Logger
	at java.base/jdk.internal.loader.BuiltinClassLoader.loadClass(BuiltinClassLoader.java:641)
	at java.base/jdk.internal.loader.ClassLoaders$AppClassLoader.loadClass(ClassLoaders.java:188)
	at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:526)
	... 4 more
```
Not sure why it's not working.
